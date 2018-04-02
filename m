From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't find libcdparanoia nor flac encoder
Date: Mon, 02 Apr 2018 11:10:08 +0000
Message-ID: <38325.c377908622@nixpkgs.nixlore.dev>
In-Reply-To: <38325@nixpkgs.nixlore.dev>
References: <38325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38325#issuecomment-377908622
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a full log from the following steps:
- Launch K3b
- Choose the audio CD
- Choose start ripping
- Select Flac (that I have defined manually) as the format
- Start ripping
- Error is raised
- Close dialogs and exit K3b

[k3b.log](https://github.com/NixOS/nixpkgs/files/1867931/k3b.log)
