From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: rsync-3.1.3: 1 advisory
Date: Fri, 18 Oct 2019 12:11:07 +0000
Message-ID: <70125.c543706609@nixpkgs.nixlore.dev>
In-Reply-To: <70125@nixpkgs.nixlore.dev>
References: <70125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70125#issuecomment-543706609
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus: This looks like a false positive to me, as v3.1.3 contains https://git.samba.org/rsync.git/?p=rsync.git;a=patch;h=47a63d90e71d3e19e0e96052bb8c6b9cb140ecc1 and it's also mentioned in the 3.1.3 release notes: https://rsync.samba.org/security.html#s3_1_3
