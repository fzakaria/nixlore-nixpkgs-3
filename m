From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add local modifications to firejail profiles without modifying the derivation
Date: Wed, 09 May 2018 08:50:43 +0000
Message-ID: <39757.c387669561@nixpkgs.nixlore.dev>
In-Reply-To: <39757@nixpkgs.nixlore.dev>
References: <39757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39757#issuecomment-387669561
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this more of a firejail issue? We don't provide those config scripts at least. I believe the ```--profile``` arg does what you are looking for.
