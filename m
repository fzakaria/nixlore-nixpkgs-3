From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable copy-com service
Date: Tue, 13 Oct 2015 18:33:50 +0000
Message-ID: <10379.c147805780@nixpkgs.nixlore.dev>
In-Reply-To: <10379@nixpkgs.nixlore.dev>
References: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379#issuecomment-147805780
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Random idea: maybe CopyConsole tries to perform DNS lookups before the network is fully configured, fails, and doesn't try again. What does restarting the service (once you have a verified working network connection) produce?

it starts without errors
