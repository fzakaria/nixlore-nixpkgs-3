From: "polyrod" <polyrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chase: init at 0.5.2
Date: Wed, 04 Jan 2017 09:34:42 +0000
Message-ID: <21590.c270330198@nixpkgs.nixlore.dev>
In-Reply-To: <21590@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590#issuecomment-270330198
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi graham, 
in e0878ce you changed the hyphen to dash ..... the original file on the debian repo has a hyphen in its name to seperate name and version . Your change broke futchurl downloading src .
