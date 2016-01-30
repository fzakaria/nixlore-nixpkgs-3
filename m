From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make efivarfs read-only by default
Date: Sat, 30 Jan 2016 18:05:36 +0000
Message-ID: <12697.c177262950@nixpkgs.nixlore.dev>
In-Reply-To: <12697@nixpkgs.nixlore.dev>
References: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697#issuecomment-177262950
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct in understanding that your proposal is to prevent people who have purchased hardware which claims to have EFI but which does not have an EFI implementation as per the official specification (of which there are very few) from deleting efivarfs as pid 1?
