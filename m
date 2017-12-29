From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmaxima missing hicolor icon theme?
Date: Fri, 29 Dec 2017 02:15:44 +0000
Message-ID: <18479.c354387895@nixpkgs.nixlore.dev>
In-Reply-To: <18479@nixpkgs.nixlore.dev>
References: <18479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18479#issuecomment-354387895
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #31657, I now get
```
$ wxmaxima
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(1746): assert "IsOk()" failed in GetHeight(): invalid image
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(429): assert "IsOk()" failed in Scale(): invalid image
./src/gtk/bitmap.cpp(627): assert "image.IsOk()" failed in wxBitmap(): invalid image
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(1746): assert "IsOk()" failed in GetHeight(): invalid image
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(429): assert "IsOk()" failed in Scale(): invalid image
./src/gtk/bitmap.cpp(627): assert "image.IsOk()" failed in wxBitmap(): invalid image
./src/gtk/toolbar.cpp(262): assert "bitmap.IsOk()" failed in SetImage(): invalid bitmap for wxToolBar icon
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(1746): assert "IsOk()" failed in GetHeight(): invalid image
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(429): assert "IsOk()" failed in Scale(): invalid image
./src/gtk/bitmap.cpp(627): assert "image.IsOk()" failed in wxBitmap(): invalid image
./src/gtk/toolbar.cpp(262): assert "bitmap.IsOk()" failed in SetImage(): invalid bitmap for wxToolBar icon
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(1746): assert "IsOk()" failed in GetHeight(): invalid image
./src/common/image.cpp(1739): assert "IsOk()" failed in GetWidth(): invalid image
./src/common/image.cpp(429): assert "IsOk()" failed in Scale(): invalid image
./src/gtk/bitmap.cpp(627): assert "image.IsOk()" failed in wxBitmap(): invalid image
./src/gtk/toolbar.cpp(262): assert "bitmap.IsOk()" failed in SetImage(): invalid bitmap for wxToolBar icon
```

This issue doesn't prevent me from using wxMaxima, it's just a minor annoyance of dismissing the error dialogs when starting it.
