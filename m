From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcaca: make x11 optional, disabled on darwin
Date: Fri, 15 Mar 2019 09:45:11 +0000
Message-ID: <57687.c473221724@nixpkgs.nixlore.dev>
In-Reply-To: <57687@nixpkgs.nixlore.dev>
References: <57687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57687#issuecomment-473221724
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cacaclock binary fails because it can't find the font, but I guess it isn't related to this change.
