From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Sat, 20 Jun 2020 21:03:02 +0000
Message-ID: <19154.c647045107@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-647045107
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion No, what I tried to say is that the only way to make k3b function is to let it adjust the permissions of `cdrdao`, `cdrecord` and `growisofs` because those are not set correctly during the installation time. That is done in the setting dialogue below. The screenshot is after allowing the program to change the permission in the nix store. I agree it should not be the way to fix it but I do not know what the best way would be because the three programs even did not belong to cdrom group when they were installed.
![Screenshot_20200620_225712](https://user-images.githubusercontent.com/32603222/85211466-c78b4880-b349-11ea-8783-c8c9e728f9b0.png)
