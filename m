From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde5.kile: init at git 2016-02-12
Date: Fri, 12 Feb 2016 12:35:41 +0000
Message-ID: <12950.c183305363@nixpkgs.nixlore.dev>
In-Reply-To: <12950@nixpkgs.nixlore.dev>
References: <12950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12950#issuecomment-183305363
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel could you review? 

In Kile there is a button with which you can view the pdf in Okular. This does not work because okularpart is not available. I tried adding okular to buildInputs, but still, cmake complained it couldn't find okular.
