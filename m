From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Sun, 30 Oct 2022 08:25:46 +0000
Message-ID: <53631.c1296165256@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-1296165256
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does [#195936 (comment)](https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1278954466) have good merge semantics? Why don't we use that until someone has time for a cleaner solution?

No, multiple `environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = "string"` definitions do not merge (eval error).
