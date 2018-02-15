From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: update darwin patch
Date: Thu, 15 Feb 2018 18:22:55 +0000
Message-ID: <34990.c366016762@nixpkgs.nixlore.dev>
In-Reply-To: <34990@nixpkgs.nixlore.dev>
References: <34990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34990#issuecomment-366016762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34990&attempt_id=a9f32828-70f9-45f6-aaee-1760d9bfd6cc)

Partial log (click to expand)
```
these paths will be fetched (8.43 MiB download, 53.60 MiB unpacked):
  /nix/store/9vb414ad6c53v9cgij273bhybk302d75-talloc-2.1.11
  /nix/store/wc3h1ay4yjw38x647lqk9lrysh4w6afk-gamin-0.1.10
  /nix/store/z4pjg6ivazzhkphc13kqlv0amlps68yq-samba-4.7.4
copying path '/nix/store/wc3h1ay4yjw38x647lqk9lrysh4w6afk-gamin-0.1.10' from 'https://cache.nixos.org'...
copying path '/nix/store/9vb414ad6c53v9cgij273bhybk302d75-talloc-2.1.11' from 'https://cache.nixos.org'...
copying path '/nix/store/z4pjg6ivazzhkphc13kqlv0amlps68yq-samba-4.7.4' from 'https://cache.nixos.org'...
/nix/store/z4pjg6ivazzhkphc13kqlv0amlps68yq-samba-4.7.4
/nix/store/z4pjg6ivazzhkphc13kqlv0amlps68yq-samba-4.7.4
/nix/store/z4pjg6ivazzhkphc13kqlv0amlps68yq-samba-4.7.4
```
