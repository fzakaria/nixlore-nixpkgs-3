From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: fix paths related to plugins and desktop files
Date: Fri, 10 May 2019 15:23:52 +0000
Message-ID: <59940.c491328255@nixpkgs.nixlore.dev>
In-Reply-To: <59940@nixpkgs.nixlore.dev>
References: <59940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59940#issuecomment-491328255
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that there is no other DDE component that installs any plugins for `deepin-wm`, it may be more convenient now to not patch the source code to set plugins dir from environment variable. Also the wrapper is not needed currently.

@worldofpeace Do you agree?
