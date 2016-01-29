From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have several ruby_2_1_* minor versions for no apparent reason
Date: Fri, 29 Jan 2016 14:58:31 +0000
Message-ID: <6188.c176797206@nixpkgs.nixlore.dev>
In-Reply-To: <6188@nixpkgs.nixlore.dev>
References: <6188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6188#issuecomment-176797206
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We seem to have grown even more!

```
    ruby_1_9_3
    ruby_2_0_0
    ruby_2_1_0 ruby_2_1_1 ruby_2_1_2 ruby_2_1_3 ruby_2_1_6 ruby_2_1_7
    ruby_2_2_0 ruby_2_2_2 ruby_2_2_3
```

Looks like many of the new ones came from (or perhaps were just merged into one file by) @pikajude. Any reason to keep them around? I don't really know which ones are worth pruning anymore, but it still seems worth doing.
