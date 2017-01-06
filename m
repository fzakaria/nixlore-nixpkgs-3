From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: init at 2.1.1-stable
Date: Fri, 06 Jan 2017 11:14:35 +0000
Message-ID: <21689.c270883935@nixpkgs.nixlore.dev>
In-Reply-To: <21689@nixpkgs.nixlore.dev>
References: <21689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21689#issuecomment-270883935
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @FRidh 

Here's what I did: 

- Add `rev = version;`
- Rebuild the package using nix-build
- Start the executable
- Squash the commits and push to GitHub

![2017-01-06-121224_1920x1200_scrot](https://cloud.githubusercontent.com/assets/766350/21716222/82c362e6-d409-11e6-9598-182ac573b854.png)
