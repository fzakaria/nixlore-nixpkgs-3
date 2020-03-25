From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Wed, 25 Mar 2020 13:17:13 +0000
Message-ID: <83119.c603833027@nixpkgs.nixlore.dev>
In-Reply-To: <83119@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-603833027
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, imagine you had to review https://github.com/NixOS/nixpkgs/pull/79911. How confident are you that you would catch a rename or an invalid update? Now imagine you're doing that weekly.

Really the only reliable way to make sure these PRs are really okay is to fully automate the updates and ideally have them run by a trusted entity.
