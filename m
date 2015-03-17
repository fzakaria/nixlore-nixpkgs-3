From: "mdallali" <mdallali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adapt the Amazon CloudWatch Monitoring Scripts for Linux to NixOS
Date: Tue, 17 Mar 2015 10:00:39 +0000
Message-ID: <6848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6848
X-GitHub-Login: mdallali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AWS have created some scripts that allow us to push some unavailable-to-CloudWatch custom linux metrics.

AWS only shares how this can be done in some Linux ditributions and does not include NixOS.

The documentation about this can be found here : http://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/mon-scripts-perl.html

I have been trying to follow some of the cases described in the link above but ran into some issues installing the needed perl dependencies.

It would be awesome if we can add NixOS to the list of OS that allow us to use this feature.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6848
