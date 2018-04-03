From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Tue, 03 Apr 2018 10:33:26 +0000
Message-ID: <37494.c378204838@nixpkgs.nixlore.dev>
In-Reply-To: <37494@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#issuecomment-378204838
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does krunner know where to look for the plugin?

krunner looks for a `.desktop` file that should be provided by the plugin. If this plugin provides a correct one, it should be enough to install it into the system profile and run `kbuildsycoca5`.
