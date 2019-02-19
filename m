From: "cacfd3a" <cacfd3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRA 20180307 fails to run mods on Gentoo Linux
Date: Tue, 19 Feb 2019 17:22:54 +0000
Message-ID: <38925.c465228276@nixpkgs.nixlore.dev>
In-Reply-To: <38925@nixpkgs.nixlore.dev>
References: <38925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38925#issuecomment-465228276
X-GitHub-Login: cacfd3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also on Ubuntu 18.04
```Operating System: Unknown (Unix 4.18.0.15)
Runtime Version: Mono 4.6.2 (Debian 4.6.2.7+dfsg-1ubuntu1) CLR 4.0.30319.42000
Exception of type `System.TypeInitializationException`: The type initializer for 'System.Console' threw an exception.
Inner
  Exception of type `System.TypeInitializationException`: The type initializer for 'System.ConsoleDriver' threw an exception.
  Inner
    Exception of type `System.Exception`: Magic number is wrong: 542
      at System.TermInfoReader.ReadHeader (System.Byte[] buffer, System.Int32& position) [0x0002b] in <8f2c484307284b51944a1a13a14c0266>:0 
  at System.TermInfoReader..ctor (System.String term, System.String filename) [0x00065] in <8f2c484307284b51944a1a13a14c0266>:0 
  at System.TermInfoDriver..ctor (System.String term) [0x00058] in <8f2c484307284b51944a1a13a14c0266>:0 
  at System.ConsoleDriver.CreateTermInfoDriver (System.String term) [0x00000] in <8f2c484307284b51944a1a13a14c0266>:0 
  at System.ConsoleDriver..cctor () [0x00062] in <8f2c484307284b51944a1a13a14c0266>:0 
    at System.Console.SetupStreams (System.Text.Encoding inputEncoding, System.Text.Encoding outputEncoding) [0x0000a] in <8f2c484307284b51944a1a13a14c0266>:0 
  at System.Console..cctor () [0x000a8] in <8f2c484307284b51944a1a13a14c0266>:0 
  at OpenRA.ExceptionHandler.HandleFatalError (System.Exception ex) [0x0019c] in <ae7dfa45d27e459d9f823d1b6c64b87b>:0 
  at OpenRA.Program.Main (System.String[] args) [0x0005d] in <ae7dfa45d27e459d9f823d1b6c64b87b>:0 
 ```
