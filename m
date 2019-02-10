From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No browser to view Manual
Date: Sun, 10 Feb 2019 09:40:00 +0000
Message-ID: <55504.c462117769@nixpkgs.nixlore.dev>
In-Reply-To: <55504@nixpkgs.nixlore.dev>
References: <55504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55504#issuecomment-462117769
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is easier to roll down a mountain than to climb up. The learning curve here does not need to be so high.

Users should choose their browser...after they've had a chance to orient themselves on the OS. To do that, you need a browser pre-installed. If the Live disk ISO has it, it is a huge hint. The process for installing packages is also not well explained (since putting statements in a separate .nix file is a logical choice), and this could be a hands-on example of how it is done. Remember users can remove packages easily by deleting the text that installs them.

Consider including a commented statement to install Firefox as a line in the config generator.
