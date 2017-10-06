From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: init at 0.1.7
Date: Fri, 06 Oct 2017 20:11:54 +0000
Message-ID: <30105.c334858150@nixpkgs.nixlore.dev>
In-Reply-To: <30105@nixpkgs.nixlore.dev>
References: <30105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30105#issuecomment-334858150
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The app crashes for me when I select a radio station in the menu

Added gsettings_desktop_schemas as suggested, also chase down deps until it didn't crash in `nix-shell --pure`.

Would you mind trying again to see if it works now?
