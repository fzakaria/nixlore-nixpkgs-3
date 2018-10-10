From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitles-rs: init at 20180611
Date: Wed, 10 Oct 2018 08:18:01 +0000
Message-ID: <48139.c428480939@nixpkgs.nixlore.dev>
In-Reply-To: <48139@nixpkgs.nixlore.dev>
References: <48139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48139#issuecomment-428480939
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I don't have an overlay to my knowledge)
`makeWrapper` in the args appears unused.
What happens if you make `doCheck` true ? Do you mind leaving a comment about what fails ?
