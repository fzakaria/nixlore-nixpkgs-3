From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Thu, 24 May 2018 15:51:48 +0000
Message-ID: <41028.c391765520@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-391765520
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have been clearer. There *is* a ```notify.matrix``` component but it is not listed in ```requirements.txt``` because the functionality is provided using the ```matrix``` component (matrix vs notify.matrix) - see https://www.home-assistant.io/components/matrix/ and https://www.home-assistant.io/components/notify.matrix/
