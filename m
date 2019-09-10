From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Tue, 10 Sep 2019 10:15:15 +0000
Message-ID: <65471.c529870051@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-529870051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`m_hugefile` isn't in the removed set.  Perhaps these depend on the FS used in the temporary dir?
