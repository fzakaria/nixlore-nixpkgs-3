From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garcosim: Added tracefilegen and tracefilesim
Date: Thu, 19 May 2016 07:22:00 +0000
Message-ID: <15354.c220246806@nixpkgs.nixlore.dev>
In-Reply-To: <15354@nixpkgs.nixlore.dev>
References: <15354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15354#issuecomment-220246806
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- If they don't make releases, best take commit date of the source for version (`name = "foobar-YYYY-MM-DD";`).
- It tends to be better not to write a full builder but just modify (pre/post-)phases instead. That way one doesn't override all that automatic "magic", typically leading to less surprises. But if it causes no problems here, I think it can stay...
