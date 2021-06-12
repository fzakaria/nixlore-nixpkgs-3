From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Sat, 12 Jun 2021 16:33:52 +0000
Message-ID: <76615.c860077118@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-860077118
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I also tried to make a link from `kpackage` to `frameworkintegration`, but it didn't seem to work. Now the most often error I have in strace is:
```
536613 access("/nix/store/ln5w42yb97m7sz2vyxr7jvc69ksvach6-frameworkintegration-5.80.0/libexec/kf5/kpackagehandlers/qt.conf", F_OK) = -1 ENOENT (No such file or directory)
536613 access("/nix/store/ln5w42yb97m7sz2vyxr7jvc69ksvach6-frameworkintegration-5.80.0/libexec/kf5/kpackagehandlers/bearer/.", F_OK) = -1 ENOENT (No such file or directory)
```
