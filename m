From: "booty-bumping" <booty-bumping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Github's response to the issues with the CocoaPods repository may be relevant to this repository
Date: Wed, 09 Mar 2016 01:13:33 +0000
Message-ID: <13774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13774
X-GitHub-Login: booty-bumping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, Github has rate-limited the [CocoaPods repository](https://github.com/CocoaPods/CocoaPods) because of the scalability issues with using Github as a CDN. [Github's response is here](https://github.com/CocoaPods/CocoaPods/issues/4989#issuecomment-193772935).

NixOS uses Github in a similar manner, so it seems to me that the way NixOS distributes package sources needs to change soon. I doubt it's a major issue right now, but if NixOS becomes more popular, this could pose an issue for Github and NixOS.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13774
