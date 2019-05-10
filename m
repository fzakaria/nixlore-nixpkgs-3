From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update and add bash-language-server, typescript-language-server, and speed-test
Date: Fri, 10 May 2019 00:30:42 +0000
Message-ID: <60395.c491112734@nixpkgs.nixlore.dev>
In-Reply-To: <60395@nixpkgs.nixlore.dev>
References: <60395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60395#issuecomment-491112734
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! We're going to try a different workflow for `nodePackages`. Right now there are a number of PRs targeting `nodePackages`, and the churn makes it hard for you to keep your generated `.nix` files free of merge conflicts.

Could you please remove your generated changes, and just leave your changes in the `.json` file? That will make it easy to update, review, and merge. Then later this week we are going to generate everybody's `nodePackages` changes at once.

Thank you!

cc: @ryantm

Feel free to join us in Freenode's #nixos if you have questions about this.
