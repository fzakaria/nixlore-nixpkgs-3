From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GIMP on Darwin (use Quartz)
Date: Thu, 01 Dec 2016 17:07:54 +0000
Message-ID: <20658.c264232006@nixpkgs.nixlore.dev>
In-Reply-To: <20658@nixpkgs.nixlore.dev>
References: <20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20658#issuecomment-264232006
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johbo Okay, this should be fixable. When you run gimp, are you getting something like ```Fontconfig error: Cannot load default config file```?

We may need to have to fix the OS X version of fontconfig for this to work correctly.
