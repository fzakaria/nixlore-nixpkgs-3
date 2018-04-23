From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchFromGitLab` uses an URL endpoint, which is broken at the moment for gitlab.com
Date: Mon, 23 Apr 2018 12:52:02 +0000
Message-ID: <39200.c383563980@nixpkgs.nixlore.dev>
In-Reply-To: <39200@nixpkgs.nixlore.dev>
References: <39200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39200#issuecomment-383563980
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New information in https://gitlab.com/gitlab-org/gitlab-ce/issues/45586#note_69828451 so the archive url with "official" long term stability would be: [https://gitlab.com/api/v4/projects/procps-ng%2Fprocps/repository/archive?sha=v3.3.13](https://gitlab.com/api/v4/projects/procps-ng%2Fprocps/repository/archive?sha=v3.3.13). Beware in the original gitlab.com issue, there is a typo in the project name.

Should we jump ahead and change the URL again, to use the official long term stable url?
