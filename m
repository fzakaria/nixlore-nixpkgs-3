From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vo-amrwbenc: init at 0.1.3
Date: Mon, 19 Mar 2018 09:04:09 +0000
Message-ID: <36413.c374143370@nixpkgs.nixlore.dev>
In-Reply-To: <36413@nixpkgs.nixlore.dev>
References: <36413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36413#issuecomment-374143370
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works find on macOS for me. Can you add "platforms = stdenv.lib.platforms.unix;" to meta?
