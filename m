From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sizer: init at 1.0.0
Date: Wed, 07 Mar 2018 14:25:19 +0000
Message-ID: <36419.c371154059@nixpkgs.nixlore.dev>
In-Reply-To: <36419@nixpkgs.nixlore.dev>
References: <36419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36419#issuecomment-371154059
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the curious, here is the output from Nixpkgs:

```
Processing blobs: 224829                        
Processing trees: 774093                        
Processing commits: 145787                        
Matching commits to trees: 145787                        
Processing annotated tags: 14                        
Processing references: 1073                        
| Name                         | Value     | Level of concern               |
| ---------------------------- | --------- | ------------------------------ |
| Overall repository size      |           |                                |
| * Blobs                      |           |                                |
|   * Total size               |  22.4 GiB | **                             |
|                              |           |                                |
| Biggest objects              |           |                                |
| * Commits                    |           |                                |
|   * Maximum parents      [1] |    16     | *                              |
| * Blobs                      |           |                                |
|   * Maximum size         [2] |  23.1 MiB | **                             |
|                              |           |                                |
| History structure            |           |                                |
| * Maximum tag depth      [3] |     1     | *                              |
|                              |           |                                |
| Biggest checkouts            |           |                                |
| * Number of directories  [4] |  9.00 k   | ****                           |
| * Maximum path depth     [5] |    14     | *                              |
| * Maximum path length    [6] |   114 B   | *                              |

[1]  e12b421adde2a517c05636dd380f083723d8f64e
[2]  11bf15b53e1b4c284c18f35f6d86fd9cfb98118f (489532cd4863c8f42c6e44b8df29b62fd5331c08:tags)
[3]  69721a81d0dd010ca9a79f293e27f74634bcd2b1 (refs/tags/15.09)
[4]  69e1bff081a40f8d4af8b55d84f8c5318af9dce5 (refs/heads/init-git-sizer^{tree})
[5]  bcceb43121a0630ad75f69542acd733635c8a954 (74d963c69a6d5f3f1f969bc477046d1342eea0b3^{tree})
[6]  a97214acdd9d451cd51379f671374441848c60ae (ed7a1ac30273c1ffdf188ab0ee8f8e6fa85d7eca^{tree})
```
