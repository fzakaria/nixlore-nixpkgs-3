From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions/update-8
Date: Thu, 28 May 2020 07:45:43 +0000
Message-ID: <88843.r419856019@nixpkgs.nixlore.dev>
In-Reply-To: <88843@nixpkgs.nixlore.dev>
References: <88843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88843#pullrequestreview-419856019
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having issues with the python extension:

```
trying https://ms-python.gallery.vsassets.io/_apis/public/gallery/publisher/ms-python/extension/python/2020.5.80290/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 11 44.1M   11 5156k    0     0   136k      0  0:05:31  0:00:37  0:04:54  569k
curl: (18) transfer closed with 40970331 bytes remaining to read
** Resuming transfer from byte position 5280295
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0 44.1M    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (33) HTTP server doesn't seem to support byte ranges. Cannot resume.
```
