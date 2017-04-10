From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity3d, chrome-sandbox permissions
Date: Mon, 10 Apr 2017 22:53:47 +0000
Message-ID: <22513.c293101835@nixpkgs.nixlore.dev>
In-Reply-To: <22513@nixpkgs.nixlore.dev>
References: <22513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22513#issuecomment-293101835
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhruvio That shouldn't be relevant: this tells that our hacky library that makes Unity load won't work on 64-bit parts of Unity, but this isn't needed -- we only need it at start to fake some paths for `libcef`.
