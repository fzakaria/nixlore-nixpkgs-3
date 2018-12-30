From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix fetchFromGitLab to use repository archive downloads
Date: Sun, 30 Dec 2018 17:07:13 +0000
Message-ID: <53073.c450573918@nixpkgs.nixlore.dev>
In-Reply-To: <53073@nixpkgs.nixlore.dev>
References: <53073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53073#issuecomment-450573918
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC we use the gitlab api because it has guaranteed stability https://github.com/NixOS/nixpkgs/pull/39467.
maybe for those broken melpa packages we can override their source with https://github.com/emacsmirror/
