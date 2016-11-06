From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: option to disable/loosen reverse path filtering
Date: Sun, 06 Nov 2016 11:01:34 +0000
Message-ID: <20204.c258673694@nixpkgs.nixlore.dev>
In-Reply-To: <20204@nixpkgs.nixlore.dev>
References: <20204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20204#issuecomment-258673694
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, there is `networking.firewall.checkReversePath` and `networking.firewall.logReversePathDrops`. 

Was the firewall disabled for your tests with cjdns?
