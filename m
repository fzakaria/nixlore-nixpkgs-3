From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 11 Dec 2020 14:41:35 +0000
Message-ID: <84117.c743230982@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-743230982
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #97266 is merged, I've updated the package to the latest version & removed the override for nlohmann_json.

Since my last comment, I've also enabled QT translations, as I noticed this was also enabled on their CI.

Should finally be ready to merge now :)
