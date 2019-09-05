From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin "Unable to create io-slave. klauncher said: Unknown protocol 'baloosearch'."
Date: Thu, 05 Sep 2019 21:32:07 +0000
Message-ID: <68174.c528597494@nixpkgs.nixlore.dev>
In-Reply-To: <68174@nixpkgs.nixlore.dev>
References: <68174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68174#issuecomment-528597494
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like adding ```kdeFrameworks.baloo``` to systemPackage fixes it.
