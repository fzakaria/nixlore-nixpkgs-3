From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frandom: Remove
Date: Tue, 29 Aug 2017 23:37:49 +0000
Message-ID: <28660.c325834863@nixpkgs.nixlore.dev>
In-Reply-To: <28660@nixpkgs.nixlore.dev>
References: <28660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28660#issuecomment-325834863
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> frandom is based on the RC4 encryption algorithm, which is considered secure, and is used by several applications, including SSL.

:hankey: We should rather remove this module. The Linux random generator has improved greatly in 4.x.
