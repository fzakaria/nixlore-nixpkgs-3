From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for lustrating does not actually work as it is
Date: Sat, 20 Jun 2020 09:37:40 +0000
Message-ID: <49520.c646969375@nixpkgs.nixlore.dev>
In-Reply-To: <49520@nixpkgs.nixlore.dev>
References: <49520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49520#issuecomment-646969375
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The top comment points out *crucial* information which is missing from the documentation about NixOS Lustrate. As it stands, anyone following the documentation seems almost guaranteed to end up with a non-bootable system in a particularly awkward state: grub rescue is not a pleasant place to be!

The top comment suggests a sequence of steps which are needed to complement what is already present in the documentation. These steps allowed me to complete the lustration process pretty easily; without them, I may well have given up before finding a solution.

The original comment refers to an issue which, apparently, prevented the proposed steps from working correctly. That issue has now been closed, and my success with following the steps suggest that that particular problem has been resolved.

I feel that the missing steps should be added to the manual without delay.

I would be willing to edit the documentation to add these steps myself, but as I have only very superficial knowledge in this area

+ I would not be able to provide meaningful commentary about the steps
+ I am in no position to judge whether a better and more direct set of steps would be more appropriate.

So perhaps it would be better if someone more qualified did it.
