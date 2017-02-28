From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Tue, 28 Feb 2017 00:02:25 +0000
Message-ID: <23074.c282898067@nixpkgs.nixlore.dev>
In-Reply-To: <23074@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#issuecomment-282898067
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird.  Seems like an easy fix at least: add coreutils to buildInputs.  I'm testing that out now.
