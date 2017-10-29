From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Move my python packages to python-modules/
Date: Sun, 29 Oct 2017 16:41:00 +0000
Message-ID: <30932.c340275782@nixpkgs.nixlore.dev>
In-Reply-To: <30932@nixpkgs.nixlore.dev>
References: <30932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30932#issuecomment-340275782
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One remark. If expressions have `pname` and `version` attributes, then they can more easily be updated with `maintainers/scripts/update-python-libraries`
