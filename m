From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bump digikam to 5.1
Date: Tue, 06 Sep 2016 13:37:12 +0000
Message-ID: <17552.c244952133@nixpkgs.nixlore.dev>
In-Reply-To: <17552@nixpkgs.nixlore.dev>
References: <17552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17552#issuecomment-244952133
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news then! I'm not running any desktop environment either, and `nix-env -i digikam5` just works™. The new non-kde trash also works flawlessly (it just stores trashed files in `<dbdir>/.dtrash`).

Feel free to try it from my branch:
```
git clone https://github.com/the-kenny/nixpkgs.git -b digikam-51
cd nixpkgs
nix-env -f . -iA digikam5
```
I'll ping you as soon as the PR gets merged.
