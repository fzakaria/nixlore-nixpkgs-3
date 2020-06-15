From: "antonsmetanin" <antonsmetanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Mon, 15 Jun 2020 11:03:01 +0000
Message-ID: <86639.c644060284@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-644060284
X-GitHub-Login: antonsmetanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to successfully run Unity Editor by downgrading `file` to this commit:
https://github.com/NixOS/nixpkgs/blob/ecff7d3a56abb41d4349e48418d9c582db92b0f1/pkgs/tools/misc/file/default.nix

Still have no idea why the latest version determines the file type incorrectly.
