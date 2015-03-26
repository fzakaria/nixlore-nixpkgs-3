From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg doesn't build on Darwin
Date: Thu, 26 Mar 2015 19:25:46 +0000
Message-ID: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `youtube-dl` depends on `ffmpeg` (#6985), it would be nice if we could try to address the `ffmpeg` situation on Darwin.

Currently it won't build because of a dependency on `SDL`, which isn't supported on Darwin, but that may not be the only problem - it's just the first one currently encountered. 

cc @codyopel: in light of #6602, perhaps you'd like to suggest where/how to address platform-specific dependencies in your generic builder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7013
