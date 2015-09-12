From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security: integrate pam_mount into PAM of NixOS
Date: Sat, 12 Sep 2015 00:35:13 +0000
Message-ID: <8602.c139692584@nixpkgs.nixlore.dev>
In-Reply-To: <8602@nixpkgs.nixlore.dev>
References: <8602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8602#issuecomment-139692584
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468,

Nice to see that you got pam_mount working! I was playing with it a while back (the branch containing my failed work is here: https://github.com/obadz/nixpkgs/tree/pam_mount) but I gave up when I eventually got ecryptfs to work.

Would you mind explaining briefly what the procedure is to configure pam_mount on NixOS, maybe in the NixOS wiki near where ecryptfs is mentioned? (https://nixos.org/wiki/Encrypted_Root_on_NixOS#Encrypted_Individual_Home_Directories_with_eCryptfs)
