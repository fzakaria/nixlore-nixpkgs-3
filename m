From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Justify and document use of repositories.git meta attribute or remove it
Date: Mon, 13 May 2019 07:41:16 +0000
Message-ID: <61435.c491711026@nixpkgs.nixlore.dev>
In-Reply-To: <61435@nixpkgs.nixlore.dev>
References: <61435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61435#issuecomment-491711026
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-monitor checks if a newer version is available either by looking at the tags of the repo or the latest commit if its not using a release. (From what I can gather by quickly skimming the source)
