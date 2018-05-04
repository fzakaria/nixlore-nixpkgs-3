From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Fri, 04 May 2018 15:01:40 +0000
Message-ID: <39866.c386629186@nixpkgs.nixlore.dev>
In-Reply-To: <39866@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#issuecomment-386629186
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill: I think the next step would be a PR to use GCC8 as the default GCC version? Would it be sufficient to just `git cherry-pick` https://github.com/dtzWill/nixpkgs/commit/2e7772a0494e2c7a6bcc0c1766e6cf40137585ea from master and throw that up for PR?
