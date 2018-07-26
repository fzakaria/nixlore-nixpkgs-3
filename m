From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot change UI language in firefox and thunderbird
Date: Thu, 26 Jul 2018 22:46:22 +0000
Message-ID: <30962.c408258089@nixpkgs.nixlore.dev>
In-Reply-To: <30962@nixpkgs.nixlore.dev>
References: <30962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30962#issuecomment-408258089
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I also had the problem, here is my solution.
1. Download and Install the Language Pack and Dictionary.
2. Go to Edit>Preferences>Advanced> Config Editor
3. Search for general.useragent.locale and change it for example de-DE in favor german
4. Too change the default Spell checking language, go to Edit>Preferences>Composition>Spelling choose your language
