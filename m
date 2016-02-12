From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document PR "9.needs" labels
Date: Fri, 12 Feb 2016 07:01:32 +0000
Message-ID: <12946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12946
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR labels starting with "9.needs" require some action from PR issuer that is not clearly defined. 

For example one PR I have submitted has "needs changelog" and "needs documentation". 
`grep "changelog" ./doc/ -r` give no hit, and some directions about where to put and an example of "good" documentation would be helpful.

There should be directions in the [contributor manual](https://nixos.org/nixpkgs/manual/) about how these labels should be addressed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12946
