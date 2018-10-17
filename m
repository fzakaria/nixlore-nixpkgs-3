From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Wed, 17 Oct 2018 03:52:57 +0000
Message-ID: <48286.c430480565@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430480565
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging a few people who have used avrgcc to see what can be done to make this transition easier:

Specifically how can we get multiple compilers to work with cc-wrapper? Without knowing ICU and MCU ahead of time we are kind of stuck...

- @mguentner
- @acowley 
- @gesturbjarkason
