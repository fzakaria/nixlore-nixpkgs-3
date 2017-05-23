From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: bluetooth support is missing
Date: Tue, 23 May 2017 13:01:03 +0000
Message-ID: <6414.c303390244@nixpkgs.nixlore.dev>
In-Reply-To: <6414@nixpkgs.nixlore.dev>
References: <6414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6414#issuecomment-303390244
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bluez 5.45 only depends on Python for the tests, so if the tests are skipped, then this should not be a problem.
