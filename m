From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 14:41:01 +0000
Message-ID: <66313.r272620860@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#pullrequestreview-272620860
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need **all** installer images to run under the same user. The minimal one included.

Otherwise, this may cause issues in writing documentation, and supporting users. Assumptions will be made "they are running ____" but instead they are running ____, thus the assumption doesn't hold and they need to either run through sudo or not.

Though, I'm not saying that graphical images must be run as root, only that all installers should use the same user, and relevant installation notes fixed, if needs be.
