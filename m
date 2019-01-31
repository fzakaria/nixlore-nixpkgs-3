From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 60.4.0 -> 60.5.0
Date: Thu, 31 Jan 2019 00:36:04 +0000
Message-ID: <54935.c459167902@nixpkgs.nixlore.dev>
In-Reply-To: <54935@nixpkgs.nixlore.dev>
References: <54935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54935#issuecomment-459167902
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting `thunderbird` results in the following message and Crash Reporter.

```
ExceptionHandler::GenerateDump cloned child 26521
ExceptionHandler::SendContinueSignalToChild sent continue signal to child
ExceptionHandler::WaitForContinueSignal waiting for continue signal...
```

`--safe-mode` doesn't help. `--headless` mode is fine while `--ProfileManager` is not,  so it may be related to GUI.
