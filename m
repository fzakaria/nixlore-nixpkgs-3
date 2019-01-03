From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcharselect: initial packaging
Date: Thu, 03 Jan 2019 22:30:58 +0000
Message-ID: <53059.c451298378@nixpkgs.nixlore.dev>
In-Reply-To: <53059@nixpkgs.nixlore.dev>
References: <53059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53059#issuecomment-451298378
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Yes, it works for me. Interestingly, only certain multiple-character strings yield results: Whil *no* doesn't show anything, *non* does.
![screenshot of kcharselect, searching for `non`](https://user-images.githubusercontent.com/1479555/50665049-849bb080-0faf-11e9-88d3-cbb6cd561610.png)
