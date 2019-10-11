From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] truvari: init at 1.3.2
Date: Fri, 11 Oct 2019 20:17:27 +0000
Message-ID: <70877.c541209459@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877#issuecomment-541209459
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not possible to track what version of pyvcf on pypi matched the github repo, because there where no releases after 0.6.0. I've checked out from the last commit. From what I could see, the last changes are only test enhancements and bug fixes. I've tested truvari locally and it works.

Thanks a lot for helping out! I have learned a lot from this :-)

edit: I also added Spiral Genetics (the maker of the tool) to the long description in meta.
