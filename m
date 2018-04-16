From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add /nix/store with correct permissions
Date: Mon, 16 Apr 2018 02:55:02 +0000
Message-ID: <38837.c381466104@nixpkgs.nixlore.dev>
In-Reply-To: <38837@nixpkgs.nixlore.dev>
References: <38837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38837#issuecomment-381466104
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it did fix it for *one* image, the other has the duplicate error:

```
43155a6a7d67: Loading layer [==================================================>]  93.69MB/93.69MB
35312af7c514: Loading layer [========================================>          ]  32.77kB/40.96kB
ApplyLayer duplicates of file paths not supported stdout: {"layerSize":280}
 stderr: 
```
