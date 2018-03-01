From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 17:54:27 +0000
Message-ID: <36142.c369674915@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369674915
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I have submitted a PR upstream and also patched the source in the derivation to remove the file name collision. When upstream fixes the issue we can remove the patch in the derivation.
