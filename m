From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Selfoss : add package and module
Date: Tue, 27 Sep 2016 05:27:46 +0000
Message-ID: <18463.c249769679@nixpkgs.nixlore.dev>
In-Reply-To: <18463@nixpkgs.nixlore.dev>
References: <18463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18463#issuecomment-249769679
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@regnat 

This an interesting service, do you have an example configuration to set it up with nginx?

I am asking this because many web applications are currently tied to apache httpd with the subservices functionality.
I recently opened an issue (#18977) to think about how to make this web applications more flexible so they can be used with any server.

The idea is to have web applications that are server agnostic **and** that can be "easily" set up with any server like current subservices. (easily as in no need to write tons of rewrite rules and other configuration.) 

If you have some ideas / opinions about this topic, please share them in the issue. Thank you!
