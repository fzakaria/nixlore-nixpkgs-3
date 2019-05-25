From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 12:37:50 +0000
Message-ID: <61760.c495915321@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495915321
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now tensorflow doesn't build at all. The latest 1.13.1 version needs older Bazel than we have in nixpkgs. That'll take more time to fix, most likely by adding older Bazel as solving compatibility problems between them is a gigantic pain for Tensorflow.

Because it doesn't even start fetching I cannot check what's with the Internet access for `deps`.
