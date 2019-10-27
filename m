From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary `sentry-sdk` dependencies causing problems in python27 builds
Date: Sun, 27 Oct 2019 17:10:20 +0000
Message-ID: <72099.c546714668@nixpkgs.nixlore.dev>
In-Reply-To: <72099@nixpkgs.nixlore.dev>
References: <72099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72099#issuecomment-546714668
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying same patch to `release-19.09` solved my issues from https://github.com/NixOS/nixpkgs/issues/71940 - Octoprint is working.
