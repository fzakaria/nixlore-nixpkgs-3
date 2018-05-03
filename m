From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Thu, 03 May 2018 14:13:43 +0000
Message-ID: <39604.c386309899@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-386309899
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa the elecetron-updater is completly supressed in my last commit. The .aspar archive is basically a textfile with header which maps to js files. And the metadata of each file is the file line count and the position of the start of the file in character. So sed-ing on this file works if one does not change the netto character count of the replace.
