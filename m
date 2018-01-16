From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3-3.6.4 could not download from any binary cache
Date: Tue, 16 Jan 2018 16:34:51 +0000
Message-ID: <33852.c358021784@nixpkgs.nixlore.dev>
In-Reply-To: <33852@nixpkgs.nixlore.dev>
References: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852#issuecomment-358021784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that.  Failing downloads are transient errors.  If the package got downloaded in the meantime, it won't even try to re-download.
