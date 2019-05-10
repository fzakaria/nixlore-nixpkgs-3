From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add language-server for bash, vue, html and css
Date: Fri, 10 May 2019 00:30:32 +0000
Message-ID: <59184.c491112709@nixpkgs.nixlore.dev>
In-Reply-To: <59184@nixpkgs.nixlore.dev>
References: <59184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59184#issuecomment-491112709
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! We're going to try a different workflow for `nodePackages`. Right now there are a number of PRs targeting `nodePackages`, and the churn makes it hard for you to keep your generated `.nix` files free of merge conflicts.

Could you please remove your generated changes, and just leave your changes in the `.json` file? That will make it easy to update, review, and merge. Then later this week we are going to generate everybody's `nodePackages` changes at once.

Thank you!

cc: @ryantm

Feel free to join us in Freenode's #nixos if you have questions about this.
