From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Wed, 27 Mar 2019 17:45:19 +0000
Message-ID: <54443.c477275637@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-477275637
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak
This is very unfortunate. I think there is a problem with contributing Node.js packages to nixpkgs. The changes to the generated node-packages-v10.nix will quickly run into merge conflicts and PRs will get stalled and buried. I also suspect that we might not have enough people with node knowledge and time to review those PR's in the first place.

I think the pull requests should only update the .json file so that .nix file is updated by nodejs maintainers in a more synchronized fashion. Perhaps we could try doing this for your contribution.
