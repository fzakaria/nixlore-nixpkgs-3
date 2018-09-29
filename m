From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init androidenv.buildGradleApp
Date: Sat, 29 Sep 2018 05:13:35 +0000
Message-ID: <41855.c425616806@nixpkgs.nixlore.dev>
In-Reply-To: <41855@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855#issuecomment-425616806
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not have any tests to demonstrate the usability of the function "buildGradleApps". Shall we add some tests for it @matthewbauer?

In addition. Note that `buildGradleApps` needs `mavenDeps`. Currently from a given `gradle` project, there is no feasible way, to my knowledge, to export a list of `maven` dependencies. The feasibility of this solution to build any recent Android apps is questiionable.
